From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: 3.1.3 -> 3.2.2
Date: Fri, 27 Jan 2017 03:33:04 +0000
Message-ID: <22163.c275581829@nixpkgs.nixlore.dev>
In-Reply-To: <22163@nixpkgs.nixlore.dev>
References: <22163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22163#issuecomment-275581829
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the merge! Indeed, upgrading from ffmpeg 3.1.3 -> 3.2.2 seems to fix 9 security vulnerabilities! I checked for known vulnerabilities in 3.2.2 and did not see any.

https://www.cvedetails.com/vulnerability-list/vendor_id-3611/Ffmpeg.html

This is where I got my information, I also manually looked through the ffmpeg bug tracker
