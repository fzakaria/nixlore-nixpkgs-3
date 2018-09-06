From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] firefox-esr-52: remove, it's EOL around now
Date: Thu, 06 Sep 2018 20:23:18 +0000
Message-ID: <45787.c419228713@nixpkgs.nixlore.dev>
In-Reply-To: <45787@nixpkgs.nixlore.dev>
References: <45787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45787#issuecomment-419228713
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so how exactly are we going to do this?  Suggestion:
```
meta.knownVulnerabilities = [ "Support ended in August 2018." ];
```
