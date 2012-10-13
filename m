From: "ryao" <ryao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ZFS in kernel support.
Date: Sat, 13 Oct 2012 05:44:24 +0000
Message-ID: <145.c9401204@nixpkgs.nixlore.dev>
In-Reply-To: <145@nixpkgs.nixlore.dev>
References: <145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145#issuecomment-9401204
X-GitHub-Login: ryao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Github is awesome. I spotted this discussion because you referenced the upstream one. Anyway, Let me introduce myself. I am the Gentoo Linux ZFS maintainer and I am a regular contributor to upstream in the form of stability and compatibilty fixes. I am also listed as part of upstream's github organization, although I am strictly a volunteer.

In the past, I wrote support for newer kernels with the aim to do it before Linus tagged his release. However, my time for Linux 3.6 was too limited to finish this before Linus' tag. I posted my partial attempt in the hope that it would be useful either to me when I had time or to someone else should they have time before I did. The latter is what happened and while 3.6 support is written, I have not had adequate time to finish review of the proposed revisions to my work.

You can cherry-pick this, which is exactly what was done in Sabayon Linux. In the case of Sabayon, that was a bit rushed, but it was done under my strict guidance. My suggestion to you is to wait a few days for everyone involved at upstream to finish review. This should be merged early next week and then it would be easy to cherry pick.

Alternatively, you could also cheat by taking the version that I commit to Gentoo on the weekend after I finish my review. Historically, the version that I commit to Gentoo is logically equivalent to what is accepted into upstream.I have a strict personal rule that the only changes made to the upstream ZFS code in Gentoo's packages are stability and compatibility fixes, so you might also be interested in the other things that I back port with 3.6 support when I make that commit to Gentoo.
