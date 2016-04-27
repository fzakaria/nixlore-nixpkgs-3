From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] open-eid
Date: Wed, 27 Apr 2016 15:38:45 +0000
Message-ID: <15016.c215124077@nixpkgs.nixlore.dev>
In-Reply-To: <15016@nixpkgs.nixlore.dev>
References: <15016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15016#issuecomment-215124077
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm no, we can't fetch it from anywhere in easyway. Because it's located on private servers and downloaded at build time. We can't download during build time so that's why I've created a patch.
