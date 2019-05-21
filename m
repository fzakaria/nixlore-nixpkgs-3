From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.boto3: 1.9.96 -> 1.9.152 | botocore: 1.12.96 -> 1.12.152 | awscli:1.16.106 -> 1.16.162
Date: Tue, 21 May 2019 19:19:57 +0000
Message-ID: <61811.rc286184881@nixpkgs.nixlore.dev>
In-Reply-To: <61811.rc286131056@nixpkgs.nixlore.dev>
References: <61811@nixpkgs.nixlore.dev> <61811.rc286131056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61811#discussion_r286184881
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
> @@ -13,11 +13,11 @@
> [...]
>    pname =  "boto3";
> -  version = "1.9.96"; # N.B: if you change this, change botocore too
> +  version = "1.9.152"; # N.B: if you change this, change botocore too
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "c103241394d396ee08548b03d5d1f0f89a7ad1dfa7ccca88a47131f329cca093";
> +    sha256 = "14x0rhlz6cbilj4cmk57vz8pm6pqyb8xa0wbah4fx5nkjh9j80y1";

Fixed, seems like i used some other version hash when i was figuring out the relation between the cli boto3 and botocore
