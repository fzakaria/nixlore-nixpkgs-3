From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homeassistant: [WIP] init at 0.30.2
Date: Thu, 13 Oct 2016 11:24:36 +0000
Message-ID: <19508.c253486670@nixpkgs.nixlore.dev>
In-Reply-To: <19508@nixpkgs.nixlore.dev>
References: <19508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19508#issuecomment-253486670
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have worked with home-assistant before.

> This is ridiculously painful due to how dependencies are handled (or I'm missing something completely).

[requirements-all.txt](https://github.com/home-assistant/home-assistant/blob/dev/requirements_all.txt) includes all the packages you would possibly need. The dynamic `pip` installation is merely for convenience so you don't have to install packages you don't use.
