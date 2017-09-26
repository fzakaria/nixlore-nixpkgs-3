From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add some simple package checks
Date: Tue, 26 Sep 2017 22:34:15 +0000
Message-ID: <15004.c332355696@nixpkgs.nixlore.dev>
In-Reply-To: <15004@nixpkgs.nixlore.dev>
References: <15004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15004#issuecomment-332355696
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages that provide a C plugin API often capture things like exact compiler command lines, paths to tools like pkg-config. It's fine to have that in `.dev` outputs.
