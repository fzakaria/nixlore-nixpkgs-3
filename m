From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make using separate debugging info easier.
Date: Thu, 19 May 2016 08:54:15 +0000
Message-ID: <15539.c220265622@nixpkgs.nixlore.dev>
In-Reply-To: <15539@nixpkgs.nixlore.dev>
References: <15539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15539#issuecomment-220265622
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't including the path to the debug symbols in the executables make the executables depend on the debug symbols? That would defeat the purpose of separate debug info...
