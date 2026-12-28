From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonMetadataCheckHook: list installed module on failure
Date: Mon, 28 Dec 2026 05:12:21 +0000
Message-ID: <608179.c8139947351@nixpkgs.nixlore.dev>
In-Reply-To: <608179@nixpkgs.nixlore.dev>
References: <608179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608179#issuecomment-8139947351
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The version number is noise, isn't it?

How about we print the same information if there is a version mismatch? In that case it is pretty useful.
