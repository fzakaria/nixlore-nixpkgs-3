From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-silk: init at 0.2
Date: Sun, 15 Apr 2018 09:49:04 +0000
Message-ID: <38783.rc181576628@nixpkgs.nixlore.dev>
In-Reply-To: <38783.rc181555754@nixpkgs.nixlore.dev>
References: <38783@nixpkgs.nixlore.dev> <38783.rc181555754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38783#discussion_r181576628
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-silk/default.nix b/pkgs/development/python-modules/flask-silk/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    flask
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Adds silk icons to your Flask application or module, or extension";
> +    license = licenses.bsd2;

I was going after wikipedia[1],  which doesn't list a `bsd3`. Why do you think its 3 and not 2?

[1] https://en.wikipedia.org/wiki/BSD_licenses#3-clause_license_(%22BSD_License_2.0%22,_%22Revised_BSD_License%22,_%22New_BSD_License%22,_or_%22Modified_BSD_License%22)
