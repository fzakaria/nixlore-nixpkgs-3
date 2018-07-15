From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move note from COPYING into new file COPYING-NOTICE
Date: Sun, 15 Jul 2018 20:52:44 +0000
Message-ID: <43575.c405117515@nixpkgs.nixlore.dev>
In-Reply-To: <43575@nixpkgs.nixlore.dev>
References: <43575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43575#issuecomment-405117515
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I really don't understand the advantage of splitting this into two files, which seems like a strict pessimization (since it clutters the top-level directory even more and makes it possible that people see one file but not the other). So what if GitHub doesn't detect the license correctly? This file is intended for human consumption.
