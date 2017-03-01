From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel: wrap to keep java available at runtime
Date: Wed, 01 Mar 2017 23:11:11 +0000
Message-ID: <23288.c283502036@nixpkgs.nixlore.dev>
In-Reply-To: <23288@nixpkgs.nixlore.dev>
References: <23288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23288#issuecomment-283502036
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just try to run `bazel build sth`. Cannot reproduce. Maybe bazel keeps a link to gcc in its archive and fail when we gc that version of gcc ? I should investigate more. Unable to reproduce at this time. Strange...
