From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 15:35:02 +0000
Message-ID: <39464.rc184434317@nixpkgs.nixlore.dev>
In-Reply-To: <39464.rc184417806@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.rc184417806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184434317
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -1005,6 +1005,13 @@ but only if the <varname>doCheck</varname> variable is enabled.</para>
>      </para></listitem>
>    </varlistentry>
> 
> +  <varlistentry>
> +    <term><varname>checkInputs</varname></term>

I agree, but python and haskell builder do this anyway already and several stdenv packages do this without knowing it does not exist. No other choice for now, I think.
