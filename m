From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] QT5.6: Fixes compile error with wrong LD env variable
Date: Sun, 06 Aug 2017 08:11:31 +0000
Message-ID: <27940.r54529677@nixpkgs.nixlore.dev>
In-Reply-To: <27940@nixpkgs.nixlore.dev>
References: <27940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27940#pullrequestreview-54529677
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Still seems to fail with
```
/build/qtbase-opensource-src-5.6.2/lib/libQt5Bootstrap.a(qlatincodec.o):(.data.rel.ro._ZTI12QLatin1Codec[_ZTI12QLatin1Codec]+0x0): undefined reference to `vtable for __cxxabiv1::__si_class_type_info'
/build/qtbase-opensource-src-5.6.2/lib/libQt5Bootstrap.a(qlatincodec.o):(.data.rel.ro._ZTI13QLatin15Codec[_ZTI13QLatin15Codec]+0x0): undefined reference to `vtable for __cxxabiv1::__si_class_type_info'
collect2: error: ld returned 1 exit status
```
