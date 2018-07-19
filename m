From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nm-applet: activation of vpnc connection fails
Date: Thu, 19 Jul 2018 11:48:38 +0000
Message-ID: <43806.c406248899@nixpkgs.nixlore.dev>
In-Reply-To: <43806@nixpkgs.nixlore.dev>
References: <43806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43806#issuecomment-406248899
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce it with OpenVPN:

```
(nm-applet:927): nm-applet-WARNING **: 11:47:20.856: VPN Connection activation failed: (org.freedesktop.NetworkManager.UnknownDevice) Cannot specify device when activating VPN
```

`nmcli` indeed does work.
