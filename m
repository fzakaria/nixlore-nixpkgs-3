From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: remove restart after suspend from resume
Date: Sun, 10 Dec 2017 22:49:02 +0000
Message-ID: <32529.c350588183@nixpkgs.nixlore.dev>
In-Reply-To: <32529@nixpkgs.nixlore.dev>
References: <32529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32529#issuecomment-350588183
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have experienced such issues with NetworkManager before this PR was merged, but they were expected: I was resuming in a totally different place that had a synonymous WiFi network. (And I did not experience the delays @andir has described, so I was not even aware that NetworkManager was restarting.)
