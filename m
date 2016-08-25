From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift service tries to run even for DISPLAY-less users
Date: Thu, 25 Aug 2016 15:05:57 +0000
Message-ID: <17858.c242421503@nixpkgs.nixlore.dev>
In-Reply-To: <17858@nixpkgs.nixlore.dev>
References: <17858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17858#issuecomment-242421503
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could remove the service from the `default.target` and let users manually enable it.
