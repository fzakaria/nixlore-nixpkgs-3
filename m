From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sendgrid-python: init at 6.1.1
Date: Tue, 28 Jan 2020 22:28:22 +0000
Message-ID: <78649.rc372094575@nixpkgs.nixlore.dev>
In-Reply-To: <78649.patch.d65fdc7dac74@nixpkgs.nixlore.dev>
References: <78649@nixpkgs.nixlore.dev> <78649.patch.d65fdc7dac74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78649#discussion_r372094575
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sendgrid/sendgrid/helpers/inbound/config.yml b/pkgs/development/python-modules/sendgrid/sendgrid/helpers/inbound/config.yml
> @@ -0,0 +1,34 @@
> +# Incoming Parse endpoint

What is this file? I don't see it being used by the derivation.
