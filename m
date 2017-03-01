From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel: wrap to keep java available at runtime
Date: Wed, 01 Mar 2017 10:48:25 +0000
Message-ID: <23288.c283307718@nixpkgs.nixlore.dev>
In-Reply-To: <23288@nixpkgs.nixlore.dev>
References: <23288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23288#issuecomment-283307718
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have issues starting when there are no c compiler installed. bazel requires me to add CC=/dev/null to start, even when there are no c/cpp files in the project. Do you observe the same behavior ?
