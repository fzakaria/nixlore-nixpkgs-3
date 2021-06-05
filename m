From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pull-request-template: Add the link on tests documentation?
Date: Sat, 05 Jun 2021 17:41:47 +0000
Message-ID: <57075.rc646016783@nixpkgs.nixlore.dev>
In-Reply-To: <57075.patch.82ce893d555c@nixpkgs.nixlore.dev>
References: <57075@nixpkgs.nixlore.dev> <57075.patch.82ce893d555c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57075#discussion_r646016783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -20,7 +20,7 @@ Reviewing guidelines: https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/do
>     - [ ] NixOS
>     - [ ] macOS
>     - [ ] other Linux distributions
> -- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
> +- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change ([cf. manual documentation on how to run/write/debug tests](https://nixos.org/nixos/manual/index.html#sec-nixos-tests))

```suggestion
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change ([cf. manual documentation on how to run/write/debug tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests))
```
