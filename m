From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Documentation html output enhancements
Date: Wed, 01 Apr 2015 09:09:58 +0000
Message-ID: <7034.c88406660@nixpkgs.nixlore.dev>
In-Reply-To: <7034@nixpkgs.nixlore.dev>
References: <7034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7034#issuecomment-88406660
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attribute paths are not highlighted correctly - only the last element is coloured (e.g. in `networking.hostName`, only `hostName` is coloured).
