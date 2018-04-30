From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice constant high cpu usage.
Date: Mon, 30 Apr 2018 21:48:26 +0000
Message-ID: <37703.c385539091@nixpkgs.nixlore.dev>
In-Reply-To: <37703@nixpkgs.nixlore.dev>
References: <37703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37703#issuecomment-385539091
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me like it would be best to revert the wrapper; the cure for the high CPU usage issue seems far worse than the disease. The interface is quite unusable due to the theme issues introduced by the wrapper.
