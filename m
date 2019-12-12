From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-ca: init at 0.13.3
Date: Thu, 12 Dec 2019 17:15:32 +0000
Message-ID: <75548.rc357268017@nixpkgs.nixlore.dev>
In-Reply-To: <75548.patch.84163bf4c80c@nixpkgs.nixlore.dev>
References: <75548@nixpkgs.nixlore.dev> <75548.patch.84163bf4c80c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75548#discussion_r357268017
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-ca/default.nix b/pkgs/tools/security/step-ca/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "1i42j7v5a5qqqb9ng8irblfyzykhyws0394q3zac290ymjijxbnq";
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  meta = with lib; {
> +    description = "A private certificate authority (X.509 & SSH) & ACME server for secure automated certificate management, so you can use TLS everywhere & SSO for SSH";
> +    homepage = https://smallstep.com/certificates/;

```suggestion
    homepage = "https://smallstep.com/certificates/";
```

since the RFC 45
