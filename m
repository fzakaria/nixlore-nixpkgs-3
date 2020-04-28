From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: init at 1.7.8
Date: Tue, 28 Apr 2020 22:10:39 +0000
Message-ID: <85492.rc416954647@nixpkgs.nixlore.dev>
In-Reply-To: <85492.patch.939f72a8f4dd@nixpkgs.nixlore.dev>
References: <85492@nixpkgs.nixlore.dev> <85492.patch.939f72a8f4dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85492#discussion_r416954647
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailspring/default.nix b/pkgs/applications/networking/mailreaders/mailspring/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    longDescription = ''
> +      Mailspring is an open-source mail client forked from Nylas Mail and built with Electron.
> +      Mailspring's sync engine runs locally, but its source is not open.
> +    '';
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ toschmidt ];
> +    homepage = https://getmailspring.com;
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = platforms.x86_64;
```
