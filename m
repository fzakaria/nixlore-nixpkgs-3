From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: corrected implementation of services.exim.config
Date: Sat, 07 Jan 2017 10:43:39 +0000
Message-ID: <21727.c271076066@nixpkgs.nixlore.dev>
In-Reply-To: <21727@nixpkgs.nixlore.dev>
References: <21727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21727#issuecomment-271076066
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The config option is for a string with the actual configuration by looking at its help text:

> Verbatim Exim configuration.  This should not contain exim_user,exim_group, exim_path, or spool_directory.

The type of the option should probably be lines instead of string, though.

So :-1: for me on this one.
