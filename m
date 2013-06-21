From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinality breaks some fonts in Firefox
Date: Fri, 21 Jun 2013 20:17:43 +0000
Message-ID: <663.c19838341@nixpkgs.nixlore.dev>
In-Reply-To: <663@nixpkgs.nixlore.dev>
References: <663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/663#issuecomment-19838341
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please make it configurable then.

Every other application (whether gtk or qt based, even tk) seems to work fine. 
More than fine actually. I've been running with infinality for over a month, and with some tuning of the settings, I really found that it's a major improvement, especially for small fonts. Normally when getting tired or when the air is a bit dry I needed to squint my eyes a little (or increase font size). Since these improvements, I haven't had these issues. So for me turning infinality off would be a major regression.

I just stick to chromium for browsing. It seems firefox just cannot behave as a modern desktop application and has had font issues (on linux) since day 1. I understand changing browsers is not easy for everyone though, so I understand your point. However, as I understood it, it's possible to disable infinality/subpixel-rendering/other settings on a per-application basis. As only firefox has issues, this might be a better solution than degrading it system-wide. A config option is fine too, but it will probably cause me lots of source-builds.
