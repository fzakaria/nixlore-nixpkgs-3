From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: allow setting metadata to check
Date: Thu, 31 Dec 2026 23:34:49 +0000
Message-ID: <609849.c8268113788@nixpkgs.nixlore.dev>
In-Reply-To: <609849@nixpkgs.nixlore.dev>
References: <609849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609849#issuecomment-8268113788
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this by building `quodlibet-without-gst-plugins` with the commit at https://github.com/me-and/nixpkgs/tree/395426ffc2992e2270cceb43d5c411415268a3a5, which sets `pythonMetadataCheckName`. That now builds, where previously it failed.
