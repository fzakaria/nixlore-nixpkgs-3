From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.2 -> 2.17.0
Date: Thu, 31 May 2018 11:10:10 +0000
Message-ID: <38636.c393496603@nixpkgs.nixlore.dev>
In-Reply-To: <38636@nixpkgs.nixlore.dev>
References: <38636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38636#issuecomment-393496603
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.17.1 is also failing on Darwin. However, git-scm provides only 2.17.0 for
macOS as a download binary

On 31. May 2018, at 12:55, Will Dietz <notifications@github.com> wrote:

Don't suppose 2.17.1 is any better? If not, we may want to disable the
tests on Darwin, or at least that one. Wonder why it fails? :)

—
You are receiving this because you commented.
Reply to this email directly, view it on GitHub
<https://github.com/NixOS/nixpkgs/pull/38636#issuecomment-393493583>, or mute
the thread
<https://github.com/notifications/unsubscribe-auth/AAJS-AcCi9GJV2rwRv_i8G2V8KMBJuyIks5t38wvgaJpZM4TMHIk>
.
