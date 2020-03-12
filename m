From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl-sdr: fix cross compilation
Date: Thu, 12 Mar 2020 19:05:47 +0000
Message-ID: <82412.r373827384@nixpkgs.nixlore.dev>
In-Reply-To: <82412@nixpkgs.nixlore.dev>
References: <82412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82412#pullrequestreview-373827384
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

cmake should be moved from buildInputs to nativeBuildInputs. It should not appear both places.
