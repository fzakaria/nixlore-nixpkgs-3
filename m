From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build libinput to look for local quirks in /etc
Date: Sun, 06 Oct 2019 11:17:36 +0000
Message-ID: <70520.c538737097@nixpkgs.nixlore.dev>
In-Reply-To: <70520@nixpkgs.nixlore.dev>
References: <70520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70520#issuecomment-538737097
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's arguable whether this is The Right Thing and should we instead be providing some declarative/structured way to add local device quirks.  That said, upstream seem quite firm on the idea that local quirks are temporary and should be pushed to them for distribution in later libinput versions, so one could make a case for intentionally keeping our quirks in the same text-based format (ini files) as they will expect.
