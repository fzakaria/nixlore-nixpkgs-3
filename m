From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Solve GConf errors when running GNOME applications
Date: Tue, 30 Oct 2018 10:01:47 +0000
Message-ID: <13287.c434239903@nixpkgs.nixlore.dev>
In-Reply-To: <13287@nixpkgs.nixlore.dev>
References: <13287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13287#issuecomment-434239903
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The updated configuration is:

```nix
{
  services.dbus.packages = [ pkgs.gnome2.GConf ];
}
```
