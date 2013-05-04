From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set default kernel to 3.8
Date: Sat, 04 May 2013 15:22:36 +0000
Message-ID: <501.c17435060@nixpkgs.nixlore.dev>
In-Reply-To: <501@nixpkgs.nixlore.dev>
References: <501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501#issuecomment-17435060
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once Linux 3.9.1 comes out (in a week or so?), 3.8 will be EOL, which means no more stable updates, which means we will have to update the default kernel again if we want security fixes. The LTS kernels maintained by Greg KH are updated for at least two years. 3.4 will be updated until end of summer next year, and by end of summer this year a newer kernel will be selected to be updated for the next two years. I recommend choosing either 3.4 or the end-of-summer one (probably 3.10 or 3.11), with a preference for the newer one as we have already lost half of the stability window and will just have to upgrade again next year. I think a good long-term strategy is to switch to the most-recent LTS kernel every two years.

There are also stable kernels maintained by people other than Greg, but there is no specific plan or policy that applies to them and the latest one is 3.2 anyway.
