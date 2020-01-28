From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sendgrid-python: init at 6.1.1
Date: Tue, 28 Jan 2020 22:27:47 +0000
Message-ID: <78649.rc372094348@nixpkgs.nixlore.dev>
In-Reply-To: <78649.patch.ecf04a07a09a@nixpkgs.nixlore.dev>
References: <78649@nixpkgs.nixlore.dev> <78649.patch.ecf04a07a09a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78649#discussion_r372094348
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-http-client/default.nix b/pkgs/development/python-modules/python-http-client/default.nix
> @@ -0,0 +1,24 @@
> [...]
> + 
> + propagatedBuildInputs = [ mock ];
> + 
> +  meta = with lib; {
> +    description = "Twilio SendGrid Quickly and easily access any RESTful or RESTful-like API";
> +    homepage = https://pypi.org/project/python-http-client/;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ xfoxawy ];

I don't see `xfoxawy` in the [maintainers/maintainer-list.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix). Please add it in a separate commit.
