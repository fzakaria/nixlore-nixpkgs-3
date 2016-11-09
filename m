From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumina: init at 1.1.0-p1
Date: Wed, 09 Nov 2016 11:20:19 +0000
Message-ID: <20063.c259391573@nixpkgs.nixlore.dev>
In-Reply-To: <20063@nixpkgs.nixlore.dev>
References: <20063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20063#issuecomment-259391573
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz That is not intended. On my unstable NixOS system individual applications run without segfaulting. But the user interface was not using the system language. But that should be fixed now in PR https://github.com/NixOS/nixpkgs/pull/20273.

For instance the following is a screenshot of `lumina-calculator` running on XFCE:

![lumina-calculator](https://cloud.githubusercontent.com/assets/1217934/20136702/5e20557c-a65d-11e6-9869-4f30d0da674b.png)
