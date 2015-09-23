From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build i686 mesa with llvm 3.4
Date: Wed, 23 Sep 2015 13:12:47 +0000
Message-ID: <9983.c142595044@nixpkgs.nixlore.dev>
In-Reply-To: <9983@nixpkgs.nixlore.dev>
References: <9983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9983#issuecomment-142595044
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know, maybe leave it as it is? To me, using _OpenGL_ in a _32-bit_ qemu seems so rare a combination that I don't want to spend much energy on it. Especially when some updates will fix it soon (though not on 15.09).
