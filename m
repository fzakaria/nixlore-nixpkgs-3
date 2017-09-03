From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor module: add support for transparent proxy and dns
Date: Sun, 03 Sep 2017 16:42:49 +0000
Message-ID: <28939.c326816004@nixpkgs.nixlore.dev>
In-Reply-To: <28939@nixpkgs.nixlore.dev>
References: <28939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28939#issuecomment-326816004
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quote from SLNOS discussion:

> * `AutomapHostsSuffixes` must either be made configurable or be
> removed. The patch fixes the value to the default value. Makes no
> sense.
>
> I also don't want to have `.exit` in there for security reasons.
>
> * Same for `ClientRejectInternalAddresses` and
> `ClientDNSRejectInternalAddresses`.
>
> * `ClientRejectInternalAddresses` if made configurable should be moved
> under `optionalString cfg.client.transparentProxy.enable` block. It
> configures the proxy not the DNS.
