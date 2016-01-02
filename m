From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_This_fixes_bug_#10825_for_hexchat._Hexchat_load?= =?utf-8?q?s_enchant_library_at_=E2=80=A6?=
Date: Sat, 02 Jan 2016 11:50:49 +0000
Message-ID: <12082.c168383907@nixpkgs.nixlore.dev>
In-Reply-To: <12082@nixpkgs.nixlore.dev>
References: <12082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12082#issuecomment-168383907
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be much better if you could do that substitution directly here without abusing `LD_LIBARY_PATH`: https://github.com/hexchat/hexchat/blob/78486b49d5b688ba5054631b849f8959846cf07b/src/fe-gtk/sexy-spell-entry.c#L164
