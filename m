From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation error is blocking jobsets
Date: Sat, 24 Oct 2020 20:23:08 +0000
Message-ID: <83647.c716050323@nixpkgs.nixlore.dev>
In-Reply-To: <83647@nixpkgs.nixlore.dev>
References: <83647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83647#issuecomment-716050323
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is like #99236, I have doubts that this is related.

The following error, for #99236, didn't result in an error message being eaten by the hydra evaluator.

```
error: [json.exception.type_error.302] type must be string, but is null
```

While in the past the following would:

```
error: unexpected EOF reading a line
```

It would be better to instead follow-up in a new issue (with linking to suspect previous issues) imo.

* * *

What's that with error messages being eaten by the hydra evaluator?

 * https://github.com/NixOS/hydra/issues/728

And a new instance found (unrelated to the current issue)

 * https://github.com/NixOS/hydra/issues/822
