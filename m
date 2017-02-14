From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vint: init at 0.3.11
Date: Tue, 14 Feb 2017 07:30:40 +0000
Message-ID: <22497.c279628809@nixpkgs.nixlore.dev>
In-Reply-To: <22497@nixpkgs.nixlore.dev>
References: <22497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22497#issuecomment-279628809
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages without tests can fail to build/work without us knowing why or that it even happened. It's up to you as maintainer to choose. We prefer to have tests.
