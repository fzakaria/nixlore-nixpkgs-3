From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers: document new maintainers and team changes
Date: Wed, 15 Apr 2020 02:32:14 +0000
Message-ID: <85247.rc408545307@nixpkgs.nixlore.dev>
In-Reply-To: <85247.rc408423594@nixpkgs.nixlore.dev>
References: <85247@nixpkgs.nixlore.dev> <85247.rc408423594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85247#discussion_r408545307
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/reviewing-contributions.xml b/doc/contributing/reviewing-contributions.xml
> @@ -493,6 +493,120 @@
> [...]
> +     </para>
> +<programlisting language="nix">
> +{
> +  example = {
> +    email = "user@example.com";
> +    name = "Example User";
> +    keys = [{
> +      longkeyid = "rsa8192/0xF04F7A19AAA63AFE";

https://dkg.fifthhorseman.net/blog/openpgp-key-ids-are-not-useful.html let's ditch 'em
