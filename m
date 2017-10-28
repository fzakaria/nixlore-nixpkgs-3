From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn: cudnn_cudatoolkit9 update sha256
Date: Sat, 28 Oct 2017 14:41:33 +0000
Message-ID: <30819.c340196042@nixpkgs.nixlore.dev>
In-Reply-To: <30819@nixpkgs.nixlore.dev>
References: <30819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30819#issuecomment-340196042
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that's because nVIDIA updates CuDNN in place ._. It's not actually 7.0 but 7.0.3 now. Closed by 77046bed8a0946dbaace1d38ca49e3d85e3c6894 -- thanks!
