From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wire-desktop: init at 3.0.2816
Date: Fri, 13 Apr 2018 18:38:44 +0000
Message-ID: <38801.c381225526@nixpkgs.nixlore.dev>
In-Reply-To: <38801@nixpkgs.nixlore.dev>
References: <38801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38801#issuecomment-381225526
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When i set wire to english (what is also my system language), i can activate "Check spelling when typing" in Edit menu. But i don't get any feedback when typing. I can't activate when wire lang is german.

That has to with hunspellDicts. Are you suggesting I pull in all the dictionaries for all languages regardless of the system language? I think that's excessive for a communication app if so.
