From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Sat, 17 Jun 2017 22:16:12 +0000
Message-ID: <24986.c309243509@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-309243509
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, marmuta from onboard thinks it might have something to do with 'gsettings'. 

> [marmuta (marmuta) said 14 hours ago:	#36](https://answers.launchpad.net/onboard/+question/625302#yui_3_10_3_1_1497737303187_276)
> Do things like
> gsettings get org.onboard layout
> work?
> Or try running dconf-editor for the same with a GUI tool.

I tried adding a few packages that I thought might might provide gsettings as build inputs, but it doesn't seem to do anything or add the package. 
```
buildInputs = [ gnome3.gconf gnome3.dconf gnome3.dconf-editor ];
```

I'm not sure what should be providing gsettings.
