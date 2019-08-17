From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: use wrapQtAppsHook to fix execution
Date: Sat, 17 Aug 2019 23:18:48 +0000
Message-ID: <66796.c522277606@nixpkgs.nixlore.dev>
In-Reply-To: <66796@nixpkgs.nixlore.dev>
References: <66796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66796#issuecomment-522277606
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 19-08-17 14:11:05, Jan Malakhovski wrote:
>> can't we just use `wrapQtAppsHook` directly in the `anki` derivation?
>
>The OP post says:
>
>> ... by inheriting the hook from the `pyqtwebengine` so that QT versions match.
>
>If we do it directly, we would need add asserts to keep QT versions used in `anki` and `pyqtwebengine` synchronized, or something similarly pointless.

You're right - I missed that, and it makes a lot of sense. Thanks for
the clarification!
