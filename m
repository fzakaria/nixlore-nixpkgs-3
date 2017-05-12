From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] kmail: init at 17.04.0
Date: Fri, 12 May 2017 15:09:47 +0000
Message-ID: <20576.c301103237@nixpkgs.nixlore.dev>
In-Reply-To: <20576@nixpkgs.nixlore.dev>
References: <20576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20576#issuecomment-301103237
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kmail runs and does not crash as easily. (I can make it crash by doing 'Save as draft' on a mail when no account is set up.)

An issue is that no icons are visible except two envelopes in the 'Help' menu. Installing oxygen-icons5 does not help, not even when it is followed by `kbuildsycoca5`.
