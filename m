From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grafana phantomjs png rendering failure.
Date: Tue, 16 Aug 2016 18:38:54 +0000
Message-ID: <17182.c240196915@nixpkgs.nixlore.dev>
In-Reply-To: <17182@nixpkgs.nixlore.dev>
References: <17182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17182#issuecomment-240196915
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, weird, I have a grafana instance deployed from master a few weeks ago that can generate images for graphs without problems. It was broken before with the new version, that's why I fixed it with febcd39afa6dff017290d3c56b7c545c8e05659b.
