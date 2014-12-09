From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Postgresql: multiple instances, OpenSSL, flexible configuration
Date: Tue, 09 Dec 2014 14:36:44 +0000
Message-ID: <5271.c66291203@nixpkgs.nixlore.dev>
In-Reply-To: <5271@nixpkgs.nixlore.dev>
References: <5271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5271#issuecomment-66291203
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's wrong with the existing module?

`services.postgresql.<instance>` is not possible because it is ambiguous (since it conflicts with existing option names).
