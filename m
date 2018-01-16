From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-small: Don't attempt to access "dbus.libs", etc., don't exist
Date: Tue, 16 Jan 2018 20:03:11 +0000
Message-ID: <33811.c358087236@nixpkgs.nixlore.dev>
In-Reply-To: <33811@nixpkgs.nixlore.dev>
References: <33811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33811#issuecomment-358087236
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're interested in getting rid of the "expected" evaluation errors, that should now be possible on master via `config.handleEvalIssue`.
