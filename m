From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 21 -> 22
Date: Tue, 29 Jan 2019 12:12:16 +0000
Message-ID: <54879.c458517895@nixpkgs.nixlore.dev>
In-Reply-To: <54879@nixpkgs.nixlore.dev>
References: <54879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54879#issuecomment-458517895
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's see if the test works
@GrahamcOfBorg build openmpi infiniband-diags opensm
@GrahamcOfBorg build nixosTests.rxe
