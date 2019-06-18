From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus-node-exporter.service does not start
Date: Tue, 18 Jun 2019 17:59:53 +0000
Message-ID: <63383.c503245745@nixpkgs.nixlore.dev>
In-Reply-To: <63383@nixpkgs.nixlore.dev>
References: <63383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63383#issuecomment-503245745
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's similar to https://github.com/rycee/home-manager/pull/725 and indeed caused by a stricter config parser that came with the bump.
