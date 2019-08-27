From: "jarjee" <jarjee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mongodb: 3.4.10 -> 4.0.12
Date: Tue, 27 Aug 2019 12:46:54 +0000
Message-ID: <40082.c525284662@nixpkgs.nixlore.dev>
In-Reply-To: <40082@nixpkgs.nixlore.dev>
References: <40082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40082#issuecomment-525284662
X-GitHub-Login: jarjee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it worth adding AGPL variants? Essentially what  @alyssais suggested? I was inclined to not do that since it means that the packages will no longer update, but SSPL being non-free is causing issues. Especially since hydra doesn't run unfree tests AFAIK.
