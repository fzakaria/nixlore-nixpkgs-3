From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sendgrid-python: init at 6.1.1
Date: Mon, 03 Aug 2020 20:29:46 +0000
Message-ID: <78649.rc464645108@nixpkgs.nixlore.dev>
In-Reply-To: <78649.patch.ecf04a07a09a@nixpkgs.nixlore.dev>
References: <78649@nixpkgs.nixlore.dev> <78649.patch.ecf04a07a09a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78649#discussion_r464645108
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-http-client/default.nix b/pkgs/development/python-modules/python-http-client/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "1ncsvhb6sms2ahr737jmz1gq9ppn8yprj9v1awlnh8ylqg2scnq2";
> +  };
> + 
> + propagatedBuildInputs = [ mock ];
> + 
> +  meta = with lib; {
> +    description = "Twilio SendGrid Quickly and easily access any RESTful or RESTful-like API";
> +    homepage = https://pypi.org/project/python-http-client/;

rfc 45
```suggestion
    homepage = "https://pypi.org/project/python-http-client/";
```
