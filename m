From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix coturn to also come properly up if dhcpcd is used.
Date: Mon, 18 Sep 2017 11:36:47 +0000
Message-ID: <29415.r63322642@nixpkgs.nixlore.dev>
In-Reply-To: <29415@nixpkgs.nixlore.dev>
References: <29415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29415#pullrequestreview-63322642
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you both for the investigation! I agree that `network-online.target` is not the ideal solution but in this case we should use it.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
