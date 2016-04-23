From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Python: autogenerate PyPI source data
Date: Sat, 23 Apr 2016 16:45:00 +0000
Message-ID: <14927.c213778256@nixpkgs.nixlore.dev>
In-Reply-To: <14927@nixpkgs.nixlore.dev>
References: <14927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14927#issuecomment-213778256
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildPythonPackage` now uses by default PyPI. If only a name is given, the latest version is used. If also a version is given, then that version is used. When a `src` is given, that is used instead.
