From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] nvidia-docker: failure to find libnvidia-ml.so on LD_LIBRARY_PATH
Date: Mon, 27 Apr 2020 02:19:39 +0000
Message-ID: <83713.c619672180@nixpkgs.nixlore.dev>
In-Reply-To: <83713@nixpkgs.nixlore.dev>
References: <83713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83713#issuecomment-619672180
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@averelld Did you want to be in charge of the PR? Otherwise I can handle it. I still think there should be a discussion about the merits of whether we should bother keeping nvidia-docker  if we move to nvidia-container-toolkit (I don't see the point personally) but this at least closes out the issue.
