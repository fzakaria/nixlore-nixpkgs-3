From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-screenshot: init at 4.1.8
Date: Sat, 13 Apr 2019 23:05:56 +0000
Message-ID: <59242.c482896874@nixpkgs.nixlore.dev>
In-Reply-To: <59242@nixpkgs.nixlore.dev>
References: <59242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59242#issuecomment-482896874
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pushed another version that [...] removed debug statements

I would keep them because they help a lot spotting FHS hard coded paths in the source. There is the possibility that some of them may have unseen, or not handled yet, or introduced in new versions.
