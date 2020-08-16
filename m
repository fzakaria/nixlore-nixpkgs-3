From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [RFC] Declarative wrappers
Date: Sun, 16 Aug 2020 09:43:18 +0000
Message-ID: <85103.c674505089@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103#issuecomment-674505089
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the build instruction, see how the JSON could look for a single wrapper https://github.com/NixOS/nixpkgs/pull/95569.
I imagine we collect the instructions for all executables of a build in a single JSON file, and then have the wrappers be created.
