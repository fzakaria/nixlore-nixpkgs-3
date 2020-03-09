From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: init at 1.3.5
Date: Mon, 09 Mar 2020 01:41:57 +0000
Message-ID: <82082.c596286963@nixpkgs.nixlore.dev>
In-Reply-To: <82082@nixpkgs.nixlore.dev>
References: <82082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82082#issuecomment-596286963
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamcofborg build katago katagoWithCuda
@grahamcofborg eval "p: (p {}).katago.override { cudaSupport = true; useTcmalloc = true; }"

Please and thank you.
