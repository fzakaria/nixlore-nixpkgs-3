From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SMB2 support for CIFS
Date: Fri, 11 Nov 2016 00:14:45 +0000
Message-ID: <20232.c259846448@nixpkgs.nixlore.dev>
In-Reply-To: <20232@nixpkgs.nixlore.dev>
References: <20232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20232#issuecomment-259846448
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied in https://github.com/NixOS/nixpkgs/compare/e76b0fa7d9a1...74ecbbe4e324, but I removed the `(versionAtLeast version "3.7")` check as we don't have any kernels older than 3.10 (systemd doesn't support anything older than than anyway).
