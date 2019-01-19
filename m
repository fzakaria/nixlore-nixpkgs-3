From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jq: init at 0.1.6
Date: Sat, 19 Jan 2019 01:55:47 +0000
Message-ID: <54014.rc249228994@nixpkgs.nixlore.dev>
In-Reply-To: <54014.rc248905098@nixpkgs.nixlore.dev>
References: <54014@nixpkgs.nixlore.dev> <54014.rc248905098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54014#discussion_r249228994
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jq/jq-py-setup.patch b/pkgs/development/python-modules/jq/jq-py-setup.patch
> @@ -0,0 +1,130 @@
> +From 3f369cf8b9f7134d0792f6b141d39b5342a8274f Mon Sep 17 00:00:00 2001
> +From: Benjamin Staffin <benley@gmail.com>
> +Date: Mon, 14 Jan 2019 17:27:06 -0500
> +Subject: [PATCH] Vastly simplify setup.py for distro compatibility

yeah - a similar patch will be needed for pretty much any distribution, but it's unlikely to be accepted upstream.
