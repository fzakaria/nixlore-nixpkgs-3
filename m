From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rapid-photo-downloader: init at 0.9.9
Date: Tue, 17 Jul 2018 07:27:52 +0000
Message-ID: <36621.c405486703@nixpkgs.nixlore.dev>
In-Reply-To: <36621@nixpkgs.nixlore.dev>
References: <36621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36621#issuecomment-405486703
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, so according to upstream the tests are not automated:

> They are are a mix of transient tests used for only particular stages of development and benchmarking.

I've been using this PR without any problems so far and would be happy to see this merged. The override for `libgudev` has been resolved and I have updated the PR accordingly.
