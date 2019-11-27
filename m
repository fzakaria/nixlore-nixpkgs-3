From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No colour in alacritty when installed via `configuration.nix`
Date: Wed, 27 Nov 2019 07:09:09 +0000
Message-ID: <71300.c558960366@nixpkgs.nixlore.dev>
In-Reply-To: <71300@nixpkgs.nixlore.dev>
References: <71300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71300#issuecomment-558960366
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have alacritty installed via [`home-manager`](https://github.com/rycee/home-manager) in [`home.packages`](https://rycee.gitlab.io/home-manager/options.html#opt-home.packages):

```
$ which alacritty                                                                                           
/home/brightone/.nix-profile/bin/alacritty
```

Colors work fine in both `vim` and `nvim`:

![image](https://user-images.githubusercontent.com/12615679/69701323-59550f00-10f5-11ea-88b8-323d732936af.png)

Strangely enough, when I install alacritty via `environment.systemPackages`, colours seem to *work* in `vim`, but *don't* work in `nvim`! :eyes:
