From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures
Date: Thu, 06 Sep 2018 01:42:09 +0000
Message-ID: <45960.c418935965@nixpkgs.nixlore.dev>
In-Reply-To: <45960@nixpkgs.nixlore.dev>
References: <45960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45960#issuecomment-418935965
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things got better (mostly)!

 * https://gist.github.com/c45bd3c6ec02d3d2ebd372d0215efbad

Still a couple of jobs queued, latest evaluation as of right now.

<table>
<tr><th>Platform</th><th>PREV</th><th>NEW</th><th>P-N</th></tr>
<tr><th>i686-linux</th><td align=right>45</th><td align=right>52</td><td align=right>-7</td></tr>
<tr><th>x86_64-linux</th><td align=right>326</th><td align=right>296</td><td align=right>30</td></tr>
<tr><th>x86_64-darwin</th><td align=right>806</th><td align=right>797</td><td align=right>9</td></tr>
<tr><th>aarch64-linux</th><td align=right>1098</th><td align=right>707</td><td align=right>391</td></tr>
<tr><th>(queud)</th><td align=right>--</th><td align=right>13</td><td align=right>--</td></tr>
</table>

(Hand-crafted table, but thinking about integrating this in the reports.)
