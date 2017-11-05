From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guided installer
Date: Sun, 05 Nov 2017 11:38:08 +0000
Message-ID: <15573.c341966609@nixpkgs.nixlore.dev>
In-Reply-To: <15573@nixpkgs.nixlore.dev>
References: <15573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15573#issuecomment-341966609
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to add making the module system tooling friendly would be simple if we were to add a directory which contains a bunch of files, each having a single option definition.

Another point which might help would be to associate html form templates for each option type, and refine for some specific option declarations.  Thus we could make a web UI for tuning each of these parameters.  For example, we could a generic input type for strings, for packages, for integers, and have more specific one for timezones, keyboard layouts.
