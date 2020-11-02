From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [feat] composable buildGoModules deps
Date: Mon, 02 Nov 2020 16:37:40 +0000
Message-ID: <86465.c720584515@nixpkgs.nixlore.dev>
In-Reply-To: <86465@nixpkgs.nixlore.dev>
References: <86465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86465#issuecomment-720584515
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In line with @doronbehar's stance,
> [...]
> 
> pre-fetch `go.sum` & `go.mod` and put it alongside `default.nix`
>
> [..]
>
> If we reinvent things, without a prominent and lengthy rock solid explanation, it implicitly says "we have to reinvent because how it is now, it's plain bad you st*p*d id**ts".

1. **Never** quote me in a message where you use words such as 'stupid' or 'idiots'.
2. Review your comments _before_ posting them, and don't edit it to the point where the comment on the web is almost not recognized. 
3. Pre-fetching go.sum & go.mod files is not my _stance_, it's just an idea I brought up in [a discourse thread](https://discourse.nixos.org/t/creating-vendor-directories-directly-in-srcs-of-go-and-rust-packages-so-fixed-output-derivations-wont-be-needed/7367/) - read it thoroughly before jumping into conclusions about what people think.
4. If _you_ have an idea or a stance, write some Nix+Bash code to bring it to life, don't make a fuss about it and expect others to implement it. Consider that we lack manpower to implement changes we agree on (e.g RFC72), so the issues we less agree on or are harder to understand are the really hard issues to tackle.
